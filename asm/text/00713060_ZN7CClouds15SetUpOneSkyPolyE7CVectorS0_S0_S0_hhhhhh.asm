.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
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
public _ZN7CClouds15SetUpOneSkyPolyE7CVectorS0_S0_S0_hhhhhh
.text segment byte public use32 'CODE'
_ZN7CClouds15SetUpOneSkyPolyE7CVectorS0_S0_S0_hhhhhh:
movzx ecx, byte ptr [esp + 034h]
movzx eax, byte ptr [esp + 038h]
movzx edx, byte ptr [esp + 03Ch]
or ecx, 0FFFFFF00h
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, edx
mov edx, dword ptr ds:[TempBufferVerticesStored]
push esi
mov esi, dword ptr [esp + 8]
lea eax, [edx + edx*8]
shl eax, 2
mov dword ptr [eax + unk_c4d970], ecx
mov dword ptr [eax + TempVertexBuffer], esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [eax + unk_c4d95c], esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [eax + unk_c4d960], esi
xor esi, esi
mov dword ptr [eax + unk_c4d974], esi
mov dword ptr [eax + unk_c4d978], esi
mov dword ptr [eax + unk_c4d994], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_c4d97c], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + unk_c4d980], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + unk_c4d984], ecx
movzx ecx, byte ptr [esp + 044h]
or ecx, 0FFFFFF00h
push edi
movzx edi, byte ptr [esp + 04Ch]
mov dword ptr [eax + unk_c4d998], esi
mov dword ptr [eax + unk_c4d99c], esi
shl ecx, 8
or ecx, edi
movzx edi, byte ptr [esp + 050h]
shl ecx, 8
or ecx, edi
mov edi, dword ptr [esp + 024h]
mov dword ptr [eax + unk_c4d9b8], ecx
mov dword ptr [eax + unk_c4d9a0], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [eax + unk_c4d9a4], edi
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [eax + unk_c4d9a8], edi
mov dword ptr [eax + unk_c4d9bc], esi
mov dword ptr [eax + unk_c4d9c0], esi
mov dword ptr [eax + unk_c4d9dc], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + unk_c4d9c4], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + unk_c4d9c8], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + unk_c4d9cc], ecx
mov dword ptr [eax + unk_c4d9e0], esi
mov dword ptr [eax + unk_c4d9e4], esi
mov eax, dword ptr ds:[TempBufferIndicesStored]
mov word ptr [eax*2 + TempBufferRenderIndexList], dx
lea ecx, [edx + 2]
mov word ptr [eax*2 + unk_c4b95a], cx
lea esi, [edx + 1]
mov word ptr [eax*2 + unk_c4b95c], si
mov word ptr [eax*2 + unk_c4b95e], si
mov word ptr [eax*2 + unk_c4b960], cx
lea ecx, [edx + 3]
mov word ptr [eax*2 + unk_c4b962], cx
add eax, 6
add edx, 4
pop edi
mov dword ptr ds:[TempBufferIndicesStored], eax
mov dword ptr ds:[TempBufferVerticesStored], edx
pop esi
ret
.text ends
end
