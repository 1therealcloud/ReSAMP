.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN4CPeddlEPvi
public loc_5e47cf
.text segment byte public use32 'CODE'
_ZN4CPeddlEPvi:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
sub ecx, dword ptr [esi]
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_5e47cf
mov dword ptr [esi + 0Ch], edx
loc_5e47cf:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
