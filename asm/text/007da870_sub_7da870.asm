.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aItSAnErrorToSe:byte
extern aSameStructure_:byte
extern sub_7d3510:near
public sub_7da870
public loc_7da8aa
.text segment byte public use32 'CODE'
sub_7da870:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [esi + 054h], eax
mov eax, dword ptr [esi + 04Ch]
test eax, eax
mov dword ptr [esi + 050h], ecx
je short loc_7da8aa
push offset aItSAnErrorToSe
push esi
mov dword ptr [esi + 04Ch], 0
call near ptr sub_7d3510
push offset aSameStructure_
push esi
call near ptr sub_7d3510
add esp, 010h
loc_7da8aa:
mov dword ptr [esi + 014Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
