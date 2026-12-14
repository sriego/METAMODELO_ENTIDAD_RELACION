#region Using directives

using System;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Runtime.ConstrainedExecution;

#endregion

//
// General Information about an assembly is controlled through the following 
// set of attributes. Change these attribute values to modify the information
// associated with an assembly.
//
[assembly: AssemblyTitle(@"")]
[assembly: AssemblyDescription(@"")]
[assembly: AssemblyConfiguration("")]
[assembly: AssemblyCompany(@"UPM_IPS")]
[assembly: AssemblyProduct(@"EARSRCNRRDERAWebBD")]
[assembly: AssemblyCopyright("")]
[assembly: AssemblyTrademark("")]
[assembly: AssemblyCulture("")]
[assembly: System.Resources.NeutralResourcesLanguage("en")]

//
// Version information for an assembly consists of the following four values:
//
//      Major Version
//      Minor Version 
//      Build Number
//      Revision
//
// You can specify all the values or you can default the Revision and Build Numbers 
// by using the '*' as shown below:

[assembly: AssemblyVersion(@"1.0.0.0")]
[assembly: ComVisible(false)]
[assembly: CLSCompliant(true)]
[assembly: ReliabilityContract(Consistency.MayCorruptProcess, Cer.None)]

//
// Make the Dsl project internally visible to the DslPackage assembly
//
[assembly: InternalsVisibleTo(@"UPM_IPS.EARSRCNRRDERAWebBD.DslPackage, PublicKey=00240000048000009400000006020000002400005253413100040000010001003993CD150BC561D63B1D7D0AE30213CA0BDAE34E6D175F9F41CA3BE95F5A4864380C4D9235B92F6EA7F2CD9E36CB12143C5C80EF477363E3072A247B09646E66DD4A3FB49680BB79ECD3BA4EA2C40783C318AE71385F9CEC7774887725B18F7A32F77932BF1BF77DFF94EA326501E86909127B97D9D06A8BB3F928EE4D0D25AD")]