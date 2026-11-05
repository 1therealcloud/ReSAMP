.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetProcAddress:near
extern LoadLibraryA:near
extern unk_c9e442:byte
extern unk_c9e44e:byte
extern unk_c9e45a:byte
extern unk_c9e465:byte
extern unk_c9e469:byte
extern unk_c9e470:byte
extern unk_c9e474:byte
extern unk_c9e480:byte
extern unk_c9e484:byte
extern unk_c9e48c:byte
extern unk_c9e490:byte
extern unk_c9e495:byte
extern unk_c9e499:byte
extern unk_c9e49e:byte
extern unk_c9e4a2:byte
extern unk_c9e4ae:byte
extern unk_c9e4b2:byte
extern unk_c9e4b7:byte
extern unk_c9e4bb:byte
extern unk_c9e4c2:byte
extern unk_c9e4c6:byte
extern unk_c9e4cd:byte
extern unk_c9e4d1:byte
extern unk_c9e4da:byte
extern unk_c9e4de:byte
extern unk_c9e4e5:byte
extern unk_c9e4e9:byte
extern unk_c9e4f9:byte
extern unk_c9e4fd:byte
extern unk_c9e50b:byte
extern unk_c9e50f:byte
extern unk_c9e522:byte
extern unk_c9e61f:byte
extern unk_c9e625:byte
extern unk_c9e639:byte
extern unk_c9e645:byte
extern unk_c9e649:byte
extern unk_c9e657:byte
extern unk_c9e65b:byte
extern unk_c9e669:byte
extern unk_c9e66d:byte
extern unk_c9e678:byte
extern unk_c9e67c:byte
extern unk_c9e687:byte
public _sub_402FEC
public loc_40326c
.text segment byte public use32 'CODE'
_sub_402FEC:
lea edx, ds:[unk_c9e442]
push edx
call near ptr LoadLibraryA
cmp eax, 0
je near ptr loc_40326c
push eax
lea esi, ds:[unk_c9e44e]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e45a]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e465]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4e9]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4f9]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e469]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e470]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e67c]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e687]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e474]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e480]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e484]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e48c]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e490]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e495]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e499]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e49e]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4a2]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4ae]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4b2]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4b7]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4bb]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4c2]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4c6]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4cd]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4d1]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4da]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4de]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e4e5]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e4fd]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e50b]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e50f]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e522]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e61f]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e625]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e639]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e645]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e649]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e657]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e65b]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e669]
mov dword ptr [esi], eax
lea esi, ds:[unk_c9e66d]
push esi
lea esi, ds:[unk_c9e44e]
mov eax, dword ptr [esi]
push eax
call near ptr GetProcAddress
lea esi, ds:[unk_c9e678]
mov dword ptr [esi], eax
pop eax
loc_40326c:
ret
.text ends
end
