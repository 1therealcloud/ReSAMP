.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV13CPedAttractor:byte
extern _ZdlPv:near
extern _eh_handler_5ec410:near
public _ZN13CPedAttractorD2Ev
public loc_5ec44e
public loc_5ec45e
public loc_5ec477
public loc_5ec490
.text segment byte public use32 'CODE'
_ZN13CPedAttractorD2Ev:
push -1
push offset _eh_handler_5ec410
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV13CPedAttractor
mov ecx, dword ptr [esi + 8]
lea eax, [esi + 8]
xor edi, edi
cmp ecx, edi
mov dword ptr [esp + 014h], 2
je short loc_5ec44e
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5ec44e:
mov eax, dword ptr [esi + 030h]
cmp eax, edi
je short loc_5ec45e
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ec45e:
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
mov eax, dword ptr [esi + 020h]
cmp eax, edi
je short loc_5ec477
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ec477:
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 028h], edi
mov eax, dword ptr [esi + 010h]
cmp eax, edi
je short loc_5ec490
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ec490:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 018h], edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
