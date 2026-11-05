.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _ZN12RenderBuffer17IndicesToBeStoredE:byte
extern _ZN12RenderBuffer18VerticesToBeStoredE:byte
extern sub_707800:near
public _ZN12RenderBuffer12StartStoringEiiPPtPP18RxObjSpace3DVertex
public loc_7082a9
public loc_7082c2
.text segment byte public use32 'CODE'
_ZN12RenderBuffer12StartStoringEiiPPtPP18RxObjSpace3DVertex:
mov eax, dword ptr ds:[TempBufferIndicesStored]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
add eax, edi
cmp eax, 01000h
jl short loc_7082a9
call near ptr sub_707800
loc_7082a9:
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[TempBufferVerticesStored]
add ecx, esi
cmp ecx, 0800h
jl short loc_7082c2
call near ptr sub_707800
loc_7082c2:
mov edx, dword ptr ds:[TempBufferIndicesStored]
mov ecx, dword ptr [esp + 014h]
lea eax, [edx*2 + TempBufferRenderIndexList]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov ecx, dword ptr [esp + 018h]
lea edx, [eax + eax*8]
lea eax, [edx*4 + TempVertexBuffer]
mov dword ptr [ecx], eax
mov dword ptr ds:[_ZN12RenderBuffer17IndicesToBeStoredE], edi
pop edi
mov dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
