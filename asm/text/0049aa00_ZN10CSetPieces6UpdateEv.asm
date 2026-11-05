.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSetPieces10aSetPiecesE:byte
extern _ZN10CSetPieces12NumSetPiecesE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN9CSetPiece6UpdateEv:near
public _ZN10CSetPieces6UpdateEv
public loc_49aa42
public loc_49aa63
.text segment byte public use32 'CODE'
_ZN10CSetPieces6UpdateEv:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
push ebx
push esi
push edi
mov edi, dword ptr ds:[_ZN10CSetPieces12NumSetPiecesE]
and ecx, 7
mov eax, edi
imul eax, ecx
cdq
and edx, 7
add eax, edx
mov esi, eax
lea ebx, [ecx + 1]
mov eax, ebx
imul eax, edi
cdq
and edx, 7
add eax, edx
sar esi, 3
sar eax, 3
cmp esi, eax
jge short loc_49aa63
mov edi, esi
shl edi, 5
add edi, offset _ZN10CSetPieces10aSetPiecesE
loc_49aa42:
mov ecx, edi
call near ptr _ZN9CSetPiece6UpdateEv
mov eax, ebx
imul eax, dword ptr ds:[_ZN10CSetPieces12NumSetPiecesE]
cdq
and edx, 7
add eax, edx
inc esi
sar eax, 3
add edi, 020h
cmp esi, eax
jl short loc_49aa42
loc_49aa63:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
