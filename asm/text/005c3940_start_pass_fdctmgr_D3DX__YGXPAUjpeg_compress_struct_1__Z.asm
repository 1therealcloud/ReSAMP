.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85a310:byte
extern unk_86b300:byte
extern unk_86b308:byte
extern unk_86b310:byte
extern unk_86b318:byte
extern unk_86b320:byte
extern unk_86b328:byte
extern unk_86b330:byte
extern unk_86b338:byte
extern unk_86b340:byte
extern unk_86b348:byte
public ?start_pass_fdctmgr@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c3970
public loc_5c3987
public loc_5c399d
public loc_5c39c2
public loc_5c39de
public loc_5c39f0
public loc_5c3b46
public loc_5c3b67
.text segment byte public use32 'CODE'
?start_pass_fdctmgr@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
sub esp, 8
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 03Ch]
test ecx, ecx
mov ebp, dword ptr [esi + 0158h]
mov eax, dword ptr [esi + 044h]
mov dword ptr [esp + 8], 0
jle near ptr loc_5c3b67
add eax, 010h
push ebx
mov dword ptr [esp + 018h], eax
push edi
mov edi, edi
loc_5c3970:
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [eax]
test edi, edi
jl short loc_5c3987
cmp edi, 4
jge short loc_5c3987
mov eax, dword ptr [esi + edi*4 + 048h]
test eax, eax
jne short loc_5c399d
loc_5c3987:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 034h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c399d:
mov eax, dword ptr [esi + 0B8h]
sub eax, 2
mov ebx, dword ptr [esi + edi*4 + 048h]
je short loc_5c39c2
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp near ptr loc_5c3b46
loc_5c39c2:
mov eax, dword ptr [ebp + edi*4 + 020h]
test eax, eax
jne short loc_5c39de
mov eax, dword ptr [esi + 4]
push 0100h
push 1
push esi
call dword ptr [eax]
add esp, 0Ch
mov dword ptr [ebp + edi*4 + 020h], eax
loc_5c39de:
mov ecx, dword ptr [ebp + edi*4 + 020h]
mov edx, offset unk_86b308
mov eax, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c39f0:
movzx edi, word ptr [eax]
mov dword ptr [esp + 014h], edi
add eax, 2
add ecx, 4
fild dword ptr [esp + 014h]
add eax, 2
add ecx, 4
add eax, 2
fmul qword ptr [edx]
add ecx, 4
add eax, 2
add ecx, 4
fmul qword ptr ds:[unk_86b308]
add eax, 2
add ecx, 4
add eax, 2
fmul qword ptr ds:[unk_86b300]
add ecx, 4
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 018h]
movzx edi, word ptr [eax - 0Ah]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
fmul qword ptr ds:[unk_86b310]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 014h]
movzx edi, word ptr [eax - 8]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
fmul qword ptr ds:[unk_86b318]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 010h]
movzx edi, word ptr [eax - 6]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
fmul qword ptr ds:[unk_86b320]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 0Ch]
movzx edi, word ptr [eax - 4]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
fmul qword ptr ds:[unk_86b328]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 8]
movzx edi, word ptr [eax - 2]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
fmul qword ptr ds:[unk_86b330]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 4]
movzx edi, word ptr [eax]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx]
add eax, 2
add ecx, 4
add edx, 8
fmul qword ptr ds:[unk_86b338]
add eax, 2
add ecx, 4
cmp edx, offset unk_86b348
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 8]
movzx edi, word ptr [eax - 2]
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
fmul qword ptr [edx - 8]
fmul qword ptr ds:[unk_86b340]
fmul qword ptr ds:[unk_86b300]
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [ecx - 4]
jl near ptr loc_5c39f0
loc_5c3b46:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 03Ch]
inc eax
add edx, 054h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 01Ch], edx
jl near ptr loc_5c3970
pop edi
pop ebx
loc_5c3b67:
pop esi
pop ebp
add esp, 8
ret
db 090h,090h,090h
.text ends
end
