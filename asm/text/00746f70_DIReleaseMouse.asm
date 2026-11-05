.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17054:byte
public _DIReleaseMouse
public loc_746f9e
.text segment byte public use32 'CODE'
_DIReleaseMouse:
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 01Ch]
test eax, eax
je short loc_746f9e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [edx + 01Ch], 0
loc_746f9e:
ret
db 090h
.text ends
end
