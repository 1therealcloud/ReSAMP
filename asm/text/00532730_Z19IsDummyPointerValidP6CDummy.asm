.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
public _Z19IsDummyPointerValidP6CDummy
public loc_53275d
public loc_532761
.text segment byte public use32 'CODE'
_Z19IsDummyPointerValidP6CDummy:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
je short loc_53275d
mov esi, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
sub eax, dword ptr [esi]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_53275d
cmp edx, dword ptr [esi + 8]
jle short loc_532761
loc_53275d:
xor al, al
pop esi
ret
loc_532761:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
