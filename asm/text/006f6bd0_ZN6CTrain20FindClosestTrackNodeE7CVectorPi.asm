.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _tracksDatLineCount_iNumberOfTrackNodes:byte
extern pTrackNodes:byte
extern unk_858c48:byte
public _ZN6CTrain20FindClosestTrackNodeE7CVectorPi
public loc_6f6bf0
public loc_6f6c03
public loc_6f6c91
public loc_6f6c93
public loc_6f6ca6
.text segment byte public use32 'CODE'
_ZN6CTrain20FindClosestTrackNodeE7CVectorPi:
sub esp, 020h
push ebx
mov ebx, dword ptr [esp + 034h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], 047C34FF3h
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f6bf0:
mov eax, dword ptr [esi*4 + _tracksDatLineCount_iNumberOfTrackNodes]
xor ecx, ecx
test eax, eax
jle near ptr loc_6f6ca6
xor edx, edx
loc_6f6c03:
mov eax, dword ptr [esi*4 + pTrackNodes]
movsx ebp, word ptr [eax + edx*1]
add eax, edx
mov dword ptr [esp + 014h], ebp
movsx ebp, word ptr [eax + 2]
fild dword ptr [esp + 014h]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 014h], ebp
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 034h]
fsub st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 038h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6f6c91
fstp dword ptr [esp + 010h]
mov edi, ecx
mov dword ptr [ebx], esi
jmp short loc_6f6c93
loc_6f6c91:
fstp st(0)
loc_6f6c93:
mov eax, dword ptr [esi*4 + _tracksDatLineCount_iNumberOfTrackNodes]
inc ecx
add edx, 0Ah
cmp ecx, eax
jl near ptr loc_6f6c03
loc_6f6ca6:
inc esi
cmp esi, 4
jl near ptr loc_6f6bf0
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
