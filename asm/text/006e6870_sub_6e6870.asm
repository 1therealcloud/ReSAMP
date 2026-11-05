.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern unk_858b58:byte
extern unk_859000:byte
extern unk_859a94:byte
extern unk_c4b95a:byte
extern unk_c4b95c:byte
extern unk_c4b95e:byte
extern unk_c4b960:byte
extern unk_c4b962:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d974:byte
extern unk_c4d978:byte
extern unk_c4d97c:byte
extern unk_c4d980:byte
extern unk_c4d984:byte
extern unk_c4d994:byte
extern unk_c4d998:byte
extern unk_c4d99c:byte
extern unk_c4d9a0:byte
extern unk_c4d9a4:byte
extern unk_c4d9a8:byte
extern unk_c4d9b8:byte
extern unk_c4d9bc:byte
extern unk_c4d9c0:byte
extern unk_c4d9c4:byte
extern unk_c4d9c8:byte
extern unk_c4d9cc:byte
extern unk_c4d9dc:byte
extern unk_c4d9e0:byte
extern unk_c4d9e4:byte
public sub_6e6870
.text segment byte public use32 'CODE'
sub_6e6870:
mov ecx, dword ptr ds:[TempBufferVerticesStored]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859000]
lea eax, [ecx + ecx*8]
shl eax, 2
push esi
fst dword ptr [eax + unk_c4d974]
mov esi, 0C28C0000h
fld dword ptr [esp + 018h]
mov edx, 0FF505050h
fmul dword ptr ds:[unk_859000]
push edi
fst dword ptr [eax + unk_c4d978]
fild dword ptr [esp + 0Ch]
fst dword ptr [esp + 0Ch]
fadd dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [eax + TempVertexBuffer]
fild dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [esp + 014h]
fstp dword ptr [eax + unk_c4d95c]
mov dword ptr [eax + unk_c4d960], esi
mov dword ptr [eax + unk_c4d970], edx
fxch st(3)
fstp dword ptr [eax + unk_c4d998]
mov edi, dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859000]
fst dword ptr [esp + 010h]
fstp dword ptr [eax + unk_c4d99c]
fstp dword ptr [eax + unk_c4d97c]
fxch st(1)
fadd dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [esp + 020h]
fxch st(1)
fxch st(1)
fstp dword ptr [eax + unk_c4d980]
mov dword ptr [eax + unk_c4d984], esi
fld dword ptr [esp + 018h]
mov dword ptr [eax + unk_c4d994], edx
fmul dword ptr ds:[unk_859000]
fst dword ptr [esp + 01Ch]
fstp dword ptr [eax + unk_c4d9bc]
fstp dword ptr [eax + unk_c4d9c0]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [eax + unk_c4d9a0]
mov dword ptr [eax + unk_c4d9a4], edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [eax + unk_c4d9a8], esi
mov dword ptr [eax + unk_c4d9b8], edx
mov dword ptr [eax + unk_c4d9e0], edi
mov edi, dword ptr [esp + 010h]
mov dword ptr [eax + unk_c4d9e4], edi
fstp dword ptr [eax + unk_c4d9c4]
mov edi, dword ptr [esp + 020h]
mov dword ptr [eax + unk_c4d9c8], edi
mov dword ptr [eax + unk_c4d9cc], esi
mov dword ptr [eax + unk_c4d9dc], edx
mov eax, dword ptr ds:[TempBufferIndicesStored]
mov word ptr [eax*2 + TempBufferRenderIndexList], cx
lea edx, [ecx + 1]
mov word ptr [eax*2 + unk_c4b95a], dx
lea esi, [ecx + 2]
mov word ptr [eax*2 + unk_c4b95c], si
lea edi, [ecx + 3]
mov word ptr [eax*2 + unk_c4b95e], di
mov word ptr [eax*2 + unk_c4b960], dx
mov word ptr [eax*2 + unk_c4b962], si
add ecx, 4
add eax, 6
pop edi
mov dword ptr ds:[TempBufferVerticesStored], ecx
mov dword ptr ds:[TempBufferIndicesStored], eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
