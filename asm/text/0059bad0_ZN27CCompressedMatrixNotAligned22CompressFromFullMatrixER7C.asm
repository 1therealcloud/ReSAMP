.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_86532c:byte
public _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix
.text segment byte public use32 'CODE'
_ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
fld dword ptr [edi]
mov esi, ecx
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 0Ch], al
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 0Dh], al
fld dword ptr [edi + 8]
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 0Eh], al
fld dword ptr [edi + 010h]
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 0Fh], al
fld dword ptr [edi + 014h]
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 010h], al
fld dword ptr [edi + 018h]
fmul dword ptr ds:[unk_86532c]
call near ptr __ftol2
mov byte ptr [esi + 011h], al
mov eax, dword ptr [edi + 030h]
mov dword ptr [esi], eax
mov ecx, dword ptr [edi + 034h]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [edi + 038h]
pop edi
mov dword ptr [esi + 8], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
