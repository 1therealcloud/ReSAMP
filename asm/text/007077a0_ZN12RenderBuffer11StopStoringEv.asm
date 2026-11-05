.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern _ZN12RenderBuffer17IndicesToBeStoredE:byte
extern _ZN12RenderBuffer18VerticesToBeStoredE:byte
public _ZN12RenderBuffer11StopStoringEv
public loc_7077c0
public loc_7077e0
.text segment byte public use32 'CODE'
_ZN12RenderBuffer11StopStoringEv:
mov eax, dword ptr ds:[TempBufferIndicesStored]
mov ecx, dword ptr ds:[_ZN12RenderBuffer17IndicesToBeStoredE]
add ecx, eax
cmp eax, ecx
jge short loc_7077e0
mov edx, dword ptr ds:[TempBufferVerticesStored]
jmp short loc_7077c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7077c0:
add word ptr [eax*2 + TempBufferRenderIndexList], dx
inc eax
cmp eax, ecx
jl short loc_7077c0
add edx, dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE]
mov dword ptr ds:[TempBufferVerticesStored], edx
mov dword ptr ds:[TempBufferIndicesStored], ecx
ret
loc_7077e0:
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE]
add eax, edx
mov dword ptr ds:[TempBufferVerticesStored], eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
