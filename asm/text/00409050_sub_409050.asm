.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _streamingRequestsList:byte
extern unk_8e4cc6:byte
public _sub_409050
public loc_409070
public loc_409094
.text segment byte public use32 'CODE'
_sub_409050:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
imul edi, edi, 098h
add edi, offset _streamingRequestsList
mov ebp, 010h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_409070:
mov esi, dword ptr [edi]
cmp esi, -1
je short loc_409094
lea eax, [esi + esi*4]
mov bl, byte ptr [eax*4 + unk_8e4cc6]
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
movzx ecx, bl
push ecx
push esi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 0Ch
loc_409094:
add edi, 4
dec ebp
jne short loc_409070
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
