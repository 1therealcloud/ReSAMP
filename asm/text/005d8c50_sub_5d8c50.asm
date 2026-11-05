.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
extern unk_859a3c:byte
public sub_5d8c50
.text segment byte public use32 'CODE'
sub_5d8c50:
mov eax, dword ptr [esp + 4]
movsx ecx, byte ptr [eax]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [esp + 8]
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [ecx]
movsx edx, byte ptr [eax + 1]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [ecx + 4]
movsx edx, byte ptr [eax + 2]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [ecx + 8]
movsx edx, byte ptr [eax + 3]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [ecx + 0Ch]
movzx edx, byte ptr [eax + 4]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 010h]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 014h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
