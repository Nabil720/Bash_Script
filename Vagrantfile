Vagrant.configure("2") do |config|
  config.vm.box = "generic/ubuntu2204"

  config.vm.provider :libvirt do |libvirt|
    libvirt.memory = 2048
    libvirt.cpus = 2
    libvirt.machine_type = 'q35'

    # Only add extra disks; base box already provides root disk as vda
    libvirt.storage :file, size: '3G', type: 'qcow2', device: 'vdb'
    libvirt.storage :file, size: '2G', type: 'qcow2', device: 'vdc'
  end
end
