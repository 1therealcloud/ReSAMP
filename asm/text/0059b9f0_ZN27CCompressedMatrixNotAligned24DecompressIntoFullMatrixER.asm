.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN7CMatrix15ReorthogonaliseEv:near
extern unk_859bcc:byte
public _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
.text segment byte public use32 'CODE'
_ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
push edi
mov edi, ecx
movsx eax, byte ptr [edi + 0Ch]
mov dword ptr [esp + 8], eax
lea eax, [esi + 010h]
push eax
fild dword ptr [esp + 0Ch]
push esi
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi]
movsx ecx, byte ptr [edi + 0Dh]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 4]
movsx edx, byte ptr [edi + 0Eh]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 8]
movsx ecx, byte ptr [edi + 0Fh]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [eax]
movsx edx, byte ptr [edi + 010h]
mov dword ptr [esp + 030h], edx
lea edx, [esp + 020h]
push edx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 014h]
movsx ecx, byte ptr [edi + 011h]
mov dword ptr [esp + 034h], ecx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 018h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 028h], eax
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [edi]
mov dword ptr [esi + 030h], ecx
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 020h], eax
mov dword ptr [esi + 034h], edx
mov eax, dword ptr [edi + 8]
add esp, 0Ch
mov ecx, esi
mov dword ptr [esi + 038h], eax
call near ptr _ZN7CMatrix15ReorthogonaliseEv
pop edi
pop esi
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
