{ inputs, ... }:

{
  imports = [ (inputs.import-tree ../system) ];

  system.stateVersion = "26.11";
}
