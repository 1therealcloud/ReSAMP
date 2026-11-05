.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem15GetMenuPositionEhPfS0_
.text segment byte public use32 'CODE'
_ZN11CMenuSystem15GetMenuPositionEhPfS0_:
movzx eax, byte ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov edx, dword ptr [ecx + 040Ch]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov eax, dword ptr [edx + 0410h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
ret
db 090h,090h,090h,090h
.text ends
end
