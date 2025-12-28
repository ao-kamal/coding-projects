# How to Download Your Substacks

This repository has been configured to download your 2 Substacks with premium content:
1. **Soul Surgery** (bonesawmd.substack.com)
2. **The Beauty of SaaS** (www.beautyofsaas.com)

## Prerequisites

You need:
- Python 3.7+
- Google Chrome or Microsoft Edge browser installed
- Your Substack account credentials

## Installation

1. **Create your config file:**
```bash
cp config.example.py config.py
```

2. **Edit `config.py`** and add your Substack credentials:
```python
EMAIL = "your-email@domain.com"
PASSWORD = "your-password"
```

3. **Install the required Python packages:**
```bash
pip install -r requirements.txt
```

## Running the Scraper

### Option 1: Automatic (Both Substacks)

Run the provided script to download both Substacks:

**On Mac/Linux:**
```bash
chmod +x download_substacks.sh
./download_substacks.sh
```

**On Windows:**
```bash
python substack_scraper.py -u https://bonesawmd.substack.com -p -n 0 --headless
python substack_scraper.py -u https://www.beautyofsaas.com -p -n 0 --headless
```

### Option 2: Manual (One at a time)

**Soul Surgery:**
```bash
python substack_scraper.py -u https://bonesawmd.substack.com -p -n 0 --headless
```

**The Beauty of SaaS:**
```bash
python substack_scraper.py -u https://www.beautyofsaas.com -p -n 0 --headless
```

## Output

Your downloaded content will be in:
- **Markdown files**: `substack_md_files/[author-name]/`
- **HTML files**: `substack_html_pages/[author-name]/`
- **Browse interface**: `substack_html_pages/bonesawmd.html` and `substack_html_pages/beautyofsaas.html`

## Troubleshooting

### If you get a browser error:
- Remove `--headless` flag to see what's happening
- Make sure Chrome/Edge is installed and up to date
- Try running without `--headless` first to debug

### If login fails:
- Check your credentials in `config.py`
- Try logging in manually at substack.com to verify your account
- If you see a CAPTCHA, run without `--headless` flag

### If you only want some posts:
Replace `-n 0` with `-n 10` to download only 10 posts (for testing)

## Notes

- **Modified for Chrome**: This version uses Chrome instead of Edge (works on all platforms)
- **Configured for your Substacks**: The download script is already set up for:
  - Soul Surgery (bonesawmd.substack.com)
  - The Beauty of SaaS (www.beautyofsaas.com)
- **All posts**: `-n 0` means download ALL posts from both Substacks
- **Premium content**: The `-p` flag enables premium scraping with login

## Security Note

`config.py` contains your credentials in plain text and is excluded from git (in `.gitignore`). Never commit this file!
