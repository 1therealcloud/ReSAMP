.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae70:byte
public sub_781ed0
public loc_781ee2
public loc_781eef
public loc_781ef5
.text segment byte public use32 'CODE'
sub_781ed0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi], offset unk_87ae70
je short loc_781ef5
jmp short loc_781eef
loc_781ee2:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 0Ch], eax
and dword ptr [ecx + 0Ch], 0
loc_781eef:
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_781ef5:
cmp dword ptr [esi + 0Ch], 0
jne short loc_781ee2
pop esi
ret
.text ends
end
