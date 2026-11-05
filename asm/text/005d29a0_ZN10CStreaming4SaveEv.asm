.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern unk_8e4cc6:byte
extern unk_9654b6:byte
public _ZN10CStreaming4SaveEv
public loc_5d29b0
public loc_5d29c1
.text segment byte public use32 'CODE'
_ZN10CStreaming4SaveEv:
push ecx
push esi
mov esi, offset unk_8e4cc6
jmp short loc_5d29b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d29b0:
cmp byte ptr [esi + 0Ah], 1
mov byte ptr [esp + 7], 0FFh
jne short loc_5d29c1
mov al, byte ptr [esi]
mov byte ptr [esp + 7], al
loc_5d29c1:
lea ecx, [esp + 7]
push 1
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esi, 014h
add esp, 8
cmp esi, offset unk_9654b6
jl short loc_5d29b0
mov al, 1
pop esi
pop ecx
ret
.text ends
end
