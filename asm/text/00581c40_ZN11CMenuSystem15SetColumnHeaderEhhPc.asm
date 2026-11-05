.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem15SetColumnHeaderEhhPc
public loc_581c63
public loc_581c6e
.text segment byte public use32 'CODE'
_ZN11CMenuSystem15SetColumnHeaderEhhPc:
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
movzx eax, byte ptr [esp + 8]
je short loc_581c6e
movzx edx, byte ptr [esp + 4]
mov edx, dword ptr [edx*4 + _ZN11CMenuSystem9MenuInUseE]
lea eax, [eax + eax*4]
lea edx, [edx + eax*2 + 03A4h]
loc_581c63:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_581c63
ret
loc_581c6e:
movzx ecx, byte ptr [esp + 4]
lea edx, [eax + eax*4]
mov eax, dword ptr [ecx*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + edx*2 + 03A4h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
