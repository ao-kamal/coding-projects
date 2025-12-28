#!/bin/bash
# Script to download both Substacks with premium content

echo "Downloading Soul Surgery..."
python substack_scraper.py -u https://bonesawmd.substack.com -p -n 0 --headless

echo ""
echo "Downloading The Beauty of SaaS..."
python substack_scraper.py -u https://www.beautyofsaas.com -p -n 0 --headless

echo ""
echo "Done! Check the following directories:"
echo "  - substack_md_files/bonesawmd/"
echo "  - substack_md_files/beautyofsaas/"
echo "  - substack_html_pages/bonesawmd/"
echo "  - substack_html_pages/beautyofsaas/"
