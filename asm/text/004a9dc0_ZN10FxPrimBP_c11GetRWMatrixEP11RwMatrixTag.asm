.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c7c:byte
public _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag
public loc_4a9dfa
.text segment byte public use32 'CODE'
_ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag:
push ecx
mov eax, dword ptr [ecx + 8]
xor edx, edx
cmp eax, edx
jne short loc_4a9dfa
mov eax, dword ptr [esp + 8]
mov ecx, 03F800000h
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 020h], edx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 030h], edx
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 038h], edx
pop ecx
ret 4
loc_4a9dfa:
movsx eax, word ptr [eax]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 2]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 4]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 4]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 8]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 6]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 010h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 8]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 0Ah]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 018h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 0Ch]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 020h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 0Eh]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 024h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 010h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 028h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 012h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 030h]
mov edx, dword ptr [ecx + 8]
movsx edx, word ptr [edx + 014h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [ecx + 8]
movsx edx, word ptr [ecx + 016h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 038h]
pop ecx
ret 4
db 090h,090h,090h
.text ends
end
