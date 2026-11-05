.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b88:byte
public sub_40f640
.text segment byte public use32 'CODE'
sub_40f640:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 028h]
lea eax, [eax + eax*2]
shl eax, 1
movsx edx, word ptr [eax + edx*1]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [esp + 4]
push esi
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx]
mov esi, dword ptr [ecx + 028h]
movsx esi, word ptr [eax + esi*1 + 2]
mov dword ptr [esp + 0Ch], esi
pop esi
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx + 4]
mov ecx, dword ptr [ecx + 028h]
movsx eax, word ptr [eax + ecx*1 + 4]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx + 8]
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
