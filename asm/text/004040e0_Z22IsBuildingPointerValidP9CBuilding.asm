.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools16ms_pBuildingPoolE:byte
public _Z22IsBuildingPointerValidP9CBuilding
public loc_4040eb
public loc_40411d
.text segment byte public use32 'CODE'
_Z22IsBuildingPointerValidP9CBuilding:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_4040eb
xor al, al
ret
loc_4040eb:
push esi
mov esi, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
sub eax, dword ptr [esi]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_40411d
cmp edx, dword ptr [esi + 8]
jge short loc_40411d
mov ecx, dword ptr [esi + 4]
cmp byte ptr [edx + ecx*1], 0
js short loc_40411d
mov al, 1
pop esi
ret
loc_40411d:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
