.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo24FindEditableMaterialListEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24FindEditableMaterialListEv:
mov al, 0FFh
mov byte ptr [ecx + 02D2h], al
mov byte ptr [ecx + 02D3h], al
mov byte ptr [ecx + 02D4h], al
mov byte ptr [ecx + 02D5h], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
