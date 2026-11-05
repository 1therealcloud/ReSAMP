.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85c6d4:byte
public sub_4cfb10
.text segment byte public use32 'CODE'
sub_4cfb10:
mov eax, dword ptr [esp + 8]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 4]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx + 4]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_85c6d4]
fstp dword ptr [ecx + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
