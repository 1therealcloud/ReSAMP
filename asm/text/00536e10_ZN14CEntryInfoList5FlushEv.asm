.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _EntryInfoNodePool:byte
public _ZN14CEntryInfoList5FlushEv
public loc_536e20
public loc_536e31
public loc_536e3d
public loc_536e49
public loc_536e79
public loc_536e7f
.text segment byte public use32 'CODE'
_ZN14CEntryInfoList5FlushEv:
push edi
mov edi, dword ptr [ecx]
test edi, edi
je short loc_536e7f
push ebx
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_536e20:
mov esi, dword ptr [ecx]
mov eax, edi
cmp esi, eax
lea edx, [edi + 010h]
mov edi, dword ptr [edx]
jne short loc_536e31
mov esi, edi
mov dword ptr [ecx], esi
loc_536e31:
mov esi, dword ptr [eax + 0Ch]
test esi, esi
je short loc_536e3d
mov ebx, dword ptr [edx]
mov dword ptr [esi + 010h], ebx
loc_536e3d:
mov edx, dword ptr [edx]
test edx, edx
je short loc_536e49
mov esi, dword ptr [eax + 0Ch]
mov dword ptr [edx + 0Ch], esi
loc_536e49:
mov esi, dword ptr ds:[_EntryInfoNodePool]
sub eax, dword ptr [esi]
mov edx, eax
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esi + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [esi + 0Ch]
jge short loc_536e79
mov dword ptr [esi + 0Ch], edx
loc_536e79:
test edi, edi
jne short loc_536e20
pop esi
pop ebx
loc_536e7f:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
