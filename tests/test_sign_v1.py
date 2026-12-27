import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric import rsa

from tools.sign_v1 import load_private_key


class LoadPrivateKeyTests(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp_dir.cleanup)
        self.path = Path(self.temp_dir.name) / "key.pem"
        self.key = rsa.generate_private_key(public_exponent=65537, key_size=2048)

    def write_key(self, encryption):
        self.path.write_bytes(self.key.private_bytes(
            serialization.Encoding.PEM,
            serialization.PrivateFormat.PKCS8,
            encryption,
        ))

    def test_unencrypted_key_does_not_prompt(self):
        self.write_key(serialization.NoEncryption())

        with patch("tools.sign_v1.getpass.getpass") as prompt:
            loaded = load_private_key(str(self.path))

        prompt.assert_not_called()
        self.assertEqual(loaded.public_key().public_numbers(), self.key.public_key().public_numbers())

    def test_encrypted_key_prompts_and_loads(self):
        self.write_key(serialization.BestAvailableEncryption(b"test-passphrase"))

        with patch("tools.sign_v1.getpass.getpass", return_value="test-passphrase") as prompt:
            loaded = load_private_key(str(self.path))

        prompt.assert_called_once()
        self.assertEqual(loaded.public_key().public_numbers(), self.key.public_key().public_numbers())

    def test_wrong_passphrase_fails_clearly(self):
        self.write_key(serialization.BestAvailableEncryption(b"test-passphrase"))

        with patch("tools.sign_v1.getpass.getpass", return_value="wrong"):
            with self.assertRaisesRegex(SystemExit, "check the passphrase"):
                load_private_key(str(self.path))


if __name__ == "__main__":
    unittest.main()
