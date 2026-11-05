.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
public _ZN6CDummydlEPv
public loc_532721
.text segment byte public use32 'CODE'
_ZN6CDummydlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
sub ecx, dword ptr [esi]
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
jge short loc_532721
mov dword ptr [esi + 0Ch], edx
loc_532721:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
