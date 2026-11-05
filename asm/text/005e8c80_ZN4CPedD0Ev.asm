.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPedD2Ev:near
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN4CPedD0Ev
public loc_5e8cc5
public loc_5e8cc7
.text segment byte public use32 'CODE'
_ZN4CPedD0Ev:
push esi
push edi
mov edi, ecx
call near ptr _ZN4CPedD2Ev
test byte ptr [esp + 0Ch], 1
je short loc_5e8cc5
mov esi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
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
mov eax, edi
jge short loc_5e8cc7
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_5e8cc5:
mov eax, edi
loc_5e8cc7:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
