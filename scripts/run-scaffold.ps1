$env:PATH = "C:\Program Files\dotnet;" + $env:PATH
Set-Location "c:\Users\jenny\Desktop\projects\ERP\ztex-api"
& "C:\Users\jenny\.dotnet\tools\dotnet-ef.exe" dbcontext scaffold `
    "Server=(localdb)\MSSQLLocalDB;Database=ZTEX;Integrated Security=True;TrustServerCertificate=True;" `
    Microsoft.EntityFrameworkCore.SqlServer `
    --output-dir Models/Generated `
    --context ZtexScaffoldContext `
    --namespace ZtexApi.Models.Generated `
    --context-namespace ZtexApi.Models.Generated `
    --no-onconfiguring `
    --force
