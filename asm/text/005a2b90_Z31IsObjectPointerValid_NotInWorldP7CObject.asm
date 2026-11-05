.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
public _Z31IsObjectPointerValid_NotInWorldP7CObject
public loc_5a2bc4
.text segment byte public use32 'CODE'
_Z31IsObjectPointerValid_NotInWorldP7CObject:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
sub ecx, dword ptr [esi]
mov eax, 013E22CBDh
imul ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5a2bc4
cmp edx, dword ptr [esi + 8]
jge short loc_5a2bc4
mov ecx, dword ptr [esi + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
pop esi
ret
loc_5a2bc4:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
