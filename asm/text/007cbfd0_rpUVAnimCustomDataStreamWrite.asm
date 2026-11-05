.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public __rpUVAnimCustomDataStreamWrite
public loc_7cbfed
.text segment byte public use32 'CODE'
__rpUVAnimCustomDataStreamWrite:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push 020h
push esi
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7cbfed
pop edi
pop esi
ret
loc_7cbfed:
lea eax, [esi + 020h]
push 020h
push eax
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
