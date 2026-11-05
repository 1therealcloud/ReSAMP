.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo13ms_currentColE:byte
extern unk_b4e3f1:byte
extern unk_b4e3f2:byte
extern unk_b4e3f3:byte
public _ZN17CVehicleModelInfo16SetVehicleColourEhhhh
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo16SetVehicleColourEhhhh:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
push ebx
mov bl, byte ptr [esp + 010h]
mov byte ptr ds:[unk_b4e3f2], bl
mov bl, byte ptr [esp + 014h]
mov byte ptr ds:[_ZN17CVehicleModelInfo13ms_currentColE], al
mov byte ptr ds:[unk_b4e3f3], bl
mov byte ptr ds:[unk_b4e3f1], dl
mov byte ptr [ecx + 02D2h], al
mov al, byte ptr [esp + 010h]
mov byte ptr [ecx + 02D5h], bl
mov byte ptr [ecx + 02D3h], dl
mov byte ptr [ecx + 02D4h], al
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
