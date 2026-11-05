.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern _ZN6CPools13ms_pEventPoolE:byte
public _ZN22CEventEditableResponseD0Ev
public loc_4b56b7
public loc_4b56b9
.text segment byte public use32 'CODE'
_ZN22CEventEditableResponseD0Ev:
push esi
call near ptr _ZN22CEventEditableResponseD2Ev
test byte ptr [esp + 8], 1
je short loc_4b56b7
mov esi, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
push ebx
mov ebx, dword ptr [esi]
mov edx, ecx
sub edx, ebx
mov eax, 078787879h
imul edx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esi + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [esi + 0Ch]
pop ebx
mov eax, ecx
jge short loc_4b56b9
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_4b56b7:
mov eax, ecx
loc_4b56b9:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
