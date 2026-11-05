.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern unk_c978f4:byte
public __rpUVAnimCustomDataStreamRead
public loc_7cbf95
public loc_7cbfac
public loc_7cbfc2
.text segment byte public use32 'CODE'
__rpUVAnimCustomDataStreamRead:
mov eax, dword ptr ds:[unk_c978f4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push edi
push 030135h
push eax
call dword ptr [ecx + 0144h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7cbf95
pop edi
pop esi
ret
loc_7cbf95:
mov edi, dword ptr [esp + 0Ch]
push 020h
push esi
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
test eax, eax
jne short loc_7cbfac
pop edi
pop esi
ret
loc_7cbfac:
lea edx, [esi + 020h]
push 020h
push edx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cbfc2
pop edi
pop esi
ret
loc_7cbfc2:
mov dword ptr [esi + 040h], 1
mov eax, esi
pop edi
pop esi
ret
db 090h,090h
.text ends
end
