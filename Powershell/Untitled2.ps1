
Connect-AzureAD

# CSV format: UserPrincipalName, DisplayName, Department, Password
$csvPath = "Path to csv"

# 3️⃣ Import CSV and create users
Import-Csv -Path $csvPath | ForEach-Object {
    try {
        $pwdProfile = New-Object -TypeName Microsoft.Open.AzureAD.Model.PasswordProfile -Property @{
            Password = $_.Password
            ForceChangePasswordNextLogin = $true
        }

        # Create user
        New-AzureADUser -DisplayName $_.DisplayName `
                        -UserPrincipalName $_.UserPrincipalName `
                        -AccountEnabled $true `
                        -MailNickname ($_.UserPrincipalName.Split('@')[0]) `
                        -PasswordProfile $pwdProfile `
                        -Department $_.Department

        Write-Host " $($_.DisplayName) created"
       foreach($user in $users){
        $targetGroupName = "GRP_$($user.Department)"
            if($groups -contains $targetGroupName){
                Add-ADGroupMember -Identity $targetGroupName -Members $user
    }

}

    } catch {
        Write-Warning "⚠ Failed to create $($_.DisplayName)"
    }
}