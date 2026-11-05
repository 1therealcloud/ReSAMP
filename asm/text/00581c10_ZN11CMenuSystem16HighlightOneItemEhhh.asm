.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem16HighlightOneItemEhhh
.text segment byte public use32 'CODE'
_ZN11CMenuSystem16HighlightOneItemEhhh:
movzx eax, byte ptr [esp + 4]
movzx ecx, byte ptr [esp + 8]
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
push ebx
mov bl, byte ptr [esp + 010h]
mov byte ptr [edx + ecx*1 + 03E2h], bl
mov eax, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + ecx*1 + 03D6h], 1
pop ebx
ret
db 090h,090h
.text ends
end
