.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem20SetColumnOrientationEhhh
.text segment byte public use32 'CODE'
_ZN11CMenuSystem20SetColumnOrientationEhhh:
movzx eax, byte ptr [esp + 4]
movzx ecx, byte ptr [esp + 8]
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esp + 0Ch]
mov byte ptr [edx + ecx*1 + 03EEh], al
ret
db 090h,090h,090h
.text ends
end
