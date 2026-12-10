import Grundloven.ChaptersI_IV
import Grundloven.ChaptersV_VII
import Grundloven.ChaptersVIII_XI
import Grundloven.Procedures
import Grundloven.Succession
import Grundloven.Citations

namespace Grundloven

def constitution : List Section := chaptersI_IV ++ chaptersV_VII ++ chaptersVIII_XI

def findSection (number : Nat) : Option Section :=
  constitution.find? (fun entry => entry.number == number)

end Grundloven
