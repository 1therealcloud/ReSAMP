.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
public _CPedPool__isAllocatedAtIndex
public loc_5e7b64
.text segment byte public use32 'CODE'
_CPedPool__isAllocatedAtIndex:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
sub ecx, dword ptr [esi]
mov eax, 041EE7CA7h
imul ecx
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5e7b64
cmp edx, dword ptr [esi + 8]
jge short loc_5e7b64
mov ecx, dword ptr [esi + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
pop esi
ret
loc_5e7b64:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
