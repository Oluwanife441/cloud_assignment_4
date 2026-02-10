  
echo "Running local pre-commit hook"

terraform fmt --recursive
fmt_status=0

terraform validate
validate_status=0

if [  -ne 0 ] || [  -ne 0 ]; then
  echo "Terraform checks failed. Commit blocked."
  exit 1
fi

exit 0
  
    
