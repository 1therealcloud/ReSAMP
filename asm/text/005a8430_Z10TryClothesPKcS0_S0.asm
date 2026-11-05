.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern aExtra1:byte
extern aFeet:byte
extern aGlasses:byte
extern aHat:byte
extern aHead:byte
extern aLegs:byte
extern aNecklace:byte
extern aTorso:byte
extern aWatch:byte
extern unk_85a50c:byte
public _Z10TryClothesPKcS0_S0_
public loc_5a845c
public loc_5a8474
public loc_5a8497
public loc_5a84bb
public loc_5a84df
public loc_5a8503
public loc_5a8527
public loc_5a854b
public loc_5a856f
public loc_5a8593
public loc_5a85b3
.text segment byte public use32 'CODE'
_Z10TryClothesPKcS0_S0_:
push ecx
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov eax, dword ptr [eax + 0480h]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
push edi
mov edi, offset unk_85a50c
mov esi, ebx
mov ecx, 2
xor edx, edx
repe cmpsb
mov dword ptr [esp + 010h], eax
jne short loc_5a845c
xor ebx, ebx
loc_5a845c:
mov ebp, dword ptr [esp + 01Ch]
mov edi, offset unk_85a50c
mov esi, ebp
mov ecx, 2
xor edx, edx
repe cmpsb
jne short loc_5a8474
xor ebp, ebp
loc_5a8474:
mov esi, dword ptr [esp + 020h]
mov edi, offset aTorso
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5a8497
mov ecx, dword ptr [eax + 4]
push edx
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a8497:
mov esi, dword ptr [esp + 020h]
mov edi, offset aLegs
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a84bb
mov ecx, dword ptr [eax + 4]
push 2
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a84bb:
mov esi, dword ptr [esp + 020h]
mov edi, offset aFeet
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a84df
mov ecx, dword ptr [eax + 4]
push 3
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a84df:
mov esi, dword ptr [esp + 020h]
mov edi, offset aHead
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a8503
mov ecx, dword ptr [eax + 4]
push 1
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a8503:
mov esi, dword ptr [esp + 020h]
mov edi, offset aNecklace
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_5a8527
mov ecx, dword ptr [eax + 4]
push 0Dh
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a8527:
mov esi, dword ptr [esp + 020h]
mov edi, offset aWatch
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5a854b
mov ecx, dword ptr [eax + 4]
push 0Eh
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a854b:
mov esi, dword ptr [esp + 020h]
mov edi, offset aGlasses
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5a856f
mov ecx, dword ptr [eax + 4]
push 0Fh
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a856f:
mov esi, dword ptr [esp + 020h]
mov edi, offset aHat
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_5a8593
mov ecx, dword ptr [eax + 4]
push 010h
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
mov eax, dword ptr [esp + 010h]
loc_5a8593:
mov esi, dword ptr [esp + 020h]
mov edi, offset aExtra1
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5a85b3
mov ecx, dword ptr [eax + 4]
push 011h
push ebp
push ebx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
loc_5a85b3:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
push 0
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
