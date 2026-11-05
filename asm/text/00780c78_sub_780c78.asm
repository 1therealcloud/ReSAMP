.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_780bab:near
extern unk_87addc:byte
public sub_780c78
public loc_780c8e
.text segment byte public use32 'CODE'
sub_780c78:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
mov dword ptr [ecx], offset unk_87addc
je short loc_780c8e
movzx edx, byte ptr [eax - 1]
sub eax, edx
mov dword ptr [ecx + 0Ch], eax
loc_780c8e:
jmp near ptr sub_780bab
.text ends
end
