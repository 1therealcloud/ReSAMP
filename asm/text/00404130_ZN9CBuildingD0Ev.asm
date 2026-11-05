.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern _ZN9CBuildingD2Ev:near
public _ZN9CBuildingD0Ev
public loc_404177
public loc_404179
.text segment byte public use32 'CODE'
_ZN9CBuildingD0Ev:
push esi
push edi
mov edi, ecx
call near ptr _ZN9CBuildingD2Ev
test byte ptr [esp + 0Ch], 1
je short loc_404177
mov esi, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
mov eax, 092492493h
imul ecx
add edx, ecx
mov ecx, dword ptr [esi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
mov eax, edi
jge short loc_404179
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_404177:
mov eax, edi
loc_404179:
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
