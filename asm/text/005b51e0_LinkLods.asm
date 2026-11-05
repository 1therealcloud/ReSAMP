.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN14CBaseModelInfo20DeleteCollisionModelEv:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity16SetupBigBuildingEv:near
extern _ZN9CColAccel12addIPLEntityEPP7CEntityii:near
extern _ZN9CColAccel14isCacheLoadingEv:near
extern _ZN9CColAccel15cacheIPLSectionEPP7CEntityi:near
extern __iplInst:byte
extern __iplInstNum:byte
extern unk_858fd8:byte
extern unk_b6f118:byte
public LinkLods
public loc_5b51f0
public loc_5b520e
public loc_5b5211
public loc_5b5216
public loc_5b5227
public loc_5b523f
public loc_5b5258
public loc_5b5287
public loc_5b528e
public loc_5b52c2
public loc_5b52e4
public loc_5b52f3
public loc_5b52ff
public loc_5b531b
public loc_5b5340
public loc_5b535a
.text segment byte public use32 'CODE'
LinkLods:
push ebx
push esi
mov esi, dword ptr ds:[__iplInstNum]
xor ebx, ebx
xor edx, edx
cmp esi, ebx
jle short loc_5b5216
loc_5b51f0:
mov eax, dword ptr [edx*4 + __iplInst]
mov ecx, dword ptr [eax + 030h]
cmp ecx, -1
je short loc_5b520e
mov ecx, dword ptr [ecx*4 + __iplInst]
mov dword ptr [eax + 030h], ecx
inc byte ptr [ecx + 034h]
jmp short loc_5b5211
loc_5b520e:
mov dword ptr [eax + 030h], ebx
loc_5b5211:
inc edx
cmp edx, esi
jl short loc_5b51f0
loc_5b5216:
mov eax, dword ptr [esp + 0Ch]
lea ecx, [esi + eax*1]
test ecx, ecx
jbe near ptr loc_5b531b
push ebp
push edi
loc_5b5227:
call near ptr _ZN9CColAccel14isCacheLoadingEv
test al, al
mov eax, dword ptr ds:[__iplInstNum]
je short loc_5b523f
cmp ebx, eax
jge near ptr loc_5b52ff
jmp short loc_5b5258
loc_5b523f:
cmp ebx, eax
jl short loc_5b5258
mov edx, dword ptr ds:[__iplInstNum]
push ebx
push edx
push offset __iplInst
call near ptr _ZN9CColAccel12addIPLEntityEPP7CEntityii
add esp, 0Ch
loc_5b5258:
mov esi, dword ptr [ebx*4 + __iplInst]
mov al, byte ptr [esi + 034h]
test al, al
ja short loc_5b5287
movsx eax, word ptr [esi + 022h]
fld dword ptr ds:[unk_b6f118]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fmul dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_5b528e
loc_5b5287:
mov ecx, esi
call near ptr _ZN7CEntity16SetupBigBuildingEv
loc_5b528e:
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_5b52ff
movsx ecx, word ptr [eax + 022h]
movsx edx, word ptr [esi + 022h]
mov ebp, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov cl, byte ptr [eax + 034h]
cmp cl, 1
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
jne short loc_5b52e4
mov edx, dword ptr [esi + 01Ch]
mov ecx, 0100000h
db 085h,0D1h ; test ecx, edx
je short loc_5b52c2
or dword ptr [eax + 01Ch], ecx
loc_5b52c2:
mov eax, dword ptr [edi + 014h]
cmp dword ptr [ebp + 014h], eax
je short loc_5b52ff
test eax, eax
je short loc_5b52ff
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo20DeleteCollisionModelEv
mov edx, dword ptr [edi + 014h]
push 0
push edx
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
jmp short loc_5b52ff
loc_5b52e4:
test byte ptr [edi + 012h], 020h
je short loc_5b52f3
mov dword ptr [edi + 018h], 043C80000h
jmp short loc_5b52ff
loc_5b52f3:
dec cl
mov byte ptr [eax + 034h], cl
mov dword ptr [esi + 030h], 0
loc_5b52ff:
mov eax, dword ptr ds:[__iplInstNum]
mov ecx, dword ptr [esp + 014h]
inc ebx
add eax, ecx
cmp ebx, eax
jb near ptr loc_5b5227
mov esi, dword ptr ds:[__iplInstNum]
pop edi
pop ebp
loc_5b531b:
push esi
push offset __iplInst
call near ptr _ZN9CColAccel15cacheIPLSectionEPP7CEntityi
mov eax, dword ptr ds:[__iplInstNum]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_5b535a
jmp short loc_5b5340
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b5340:
mov edx, dword ptr [esi*4 + __iplInst]
push edx
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr ds:[__iplInstNum]
add esp, 4
inc esi
cmp esi, eax
jl short loc_5b5340
loc_5b535a:
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
