using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    public partial class EARSRCNRRDERAWebBDDomainModel
    {
        // Sobrescribimos este método para añadir nuestra regla a la lista oficial
        protected override Type[] GetCustomDomainModelTypes()
        {
            // 1. Cogemos la lista de cosas que ya tiene Visual Studio
            List<Type> types = new List<Type>(base.GetCustomDomainModelTypes());

            // 2. AÑADIMOS NUESTRA REGLA (Asegúrate de que la clase de la regla se llame así)
            types.Add(typeof(AttributeTypeChangeRule));

            // 3. Devolvemos la lista completa
            return types.ToArray();
        }
    }
}
