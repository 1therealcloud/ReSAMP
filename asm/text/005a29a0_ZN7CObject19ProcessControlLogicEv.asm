.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_SAMSITE:byte
extern MI_SAMSITE2:byte
extern MI_TRAINCROSSING:byte
extern _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali:near
extern _ZN6CRopes8FindRopeEj:near
extern _ZN7CObject23ProcessSamSiteBehaviourEv:near
extern _ZN7CObject26ProcessGarageDoorBehaviourEv:near
extern _ZN7CObject29ProcessTrainCrossingBehaviourEv:near
extern _ZN8CGarages17IsModelIndexADoorEi:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _miMagnoCrane03:byte
extern _miQuarryCranearm:byte
extern _miTraincross1:byte
extern _miTwrCraneM02:byte
extern fZero:byte
extern unk_85950c:byte
extern unk_b76bc0:byte
extern unk_b76bc4:byte
extern unk_b76bd4:byte
public _ZN7CObject19ProcessControlLogicEv
public loc_5a29c2
public loc_5a29c9
public loc_5a29e3
public loc_5a29ea
public loc_5a2a13
public loc_5a2a77
public loc_5a2ab9
public loc_5a2ad0
public loc_5a2ad3
public loc_5a2ae3
public loc_5a2aea
public loc_5a2b17
public loc_5a2b67
public loc_5a2b7f
.text segment byte public use32 'CODE'
_ZN7CObject19ProcessControlLogicEv:
sub esp, 028h
push ebx
push esi
push edi
mov edi, ecx
movsx eax, word ptr [edi + 022h]
movzx ecx, word ptr ds:[MI_SAMSITE]
cmp eax, ecx
je short loc_5a29c2
movzx edx, word ptr ds:[MI_SAMSITE2]
cmp eax, edx
jne short loc_5a29c9
loc_5a29c2:
mov ecx, edi
call near ptr _ZN7CObject23ProcessSamSiteBehaviourEv
loc_5a29c9:
movsx eax, word ptr [edi + 022h]
movzx ecx, word ptr ds:[MI_TRAINCROSSING]
cmp eax, ecx
je short loc_5a29e3
movzx edx, word ptr ds:[_miTraincross1]
cmp eax, edx
jne short loc_5a29ea
loc_5a29e3:
mov ecx, edi
call near ptr _ZN7CObject29ProcessTrainCrossingBehaviourEv
loc_5a29ea:
movsx eax, word ptr [edi + 022h]
movzx ecx, word ptr ds:[_miMagnoCrane03]
cmp eax, ecx
je short loc_5a2a13
movzx edx, word ptr ds:[_miTwrCraneM02]
cmp eax, edx
je short loc_5a2a13
movzx ecx, word ptr ds:[_miQuarryCranearm]
cmp eax, ecx
jne near ptr loc_5a2b67
loc_5a2a13:
push edi
mov dword ptr [esp + 010h], 0
xor ebx, ebx
call near ptr _ZN6CRopes8FindRopeEj
fld dword ptr ds:[fZero]
add esp, 4
fst dword ptr [esp + 010h]
test eax, eax
fst dword ptr [esp + 014h]
fst dword ptr [esp + 018h]
jl short loc_5a2a77
mov esi, eax
imul esi, esi, 0328h
fld dword ptr [esi + unk_b76bd4]
fmul dword ptr ds:[unk_85950c]
call near ptr __ftol2
fld dword ptr [esi + unk_b76bc0]
fmul dword ptr [esi + unk_b76bd4]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
mov ebx, eax
fmul dword ptr [esi + unk_b76bc4]
fsubp st(1), st(0)
fstp dword ptr [esp + 0Ch]
loc_5a2a77:
movsx eax, word ptr [edi + 022h]
movzx edx, word ptr ds:[_miMagnoCrane03]
cmp eax, edx
jne short loc_5a2ab9
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 042128F5Ch
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0BFD851ECh
mov edx, dword ptr [esp + 024h]
mov esi, 4
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
jmp short loc_5a2b17
loc_5a2ab9:
movzx ecx, word ptr ds:[_miTwrCraneM02]
cmp eax, ecx
jne short loc_5a2aea
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5a2ad0
add eax, 030h
jmp short loc_5a2ad3
loc_5a2ad0:
lea eax, [edi + 4]
loc_5a2ad3:
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
jne short loc_5a2ae3
mov esi, 5
jmp short loc_5a2b17
loc_5a2ae3:
mov esi, 7
jmp short loc_5a2b17
loc_5a2aea:
fst dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0426C0000h
mov ecx, dword ptr [esp + 024h]
mov esi, 6
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
loc_5a2b17:
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 010h]
push edx
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 034h]
fadd dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 038h]
add esp, 0Ch
push 04E20h
fstp dword ptr [esp + 034h]
push edi
push 1
push ebx
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [edx + 4], ecx
push esi
push edi
mov dword ptr [edx + 8], eax
call near ptr _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali
add esp, 028h
loc_5a2b67:
movsx ecx, word ptr [edi + 022h]
push ecx
call near ptr _ZN8CGarages17IsModelIndexADoorEi
add esp, 4
test al, al
je short loc_5a2b7f
mov ecx, edi
call near ptr _ZN7CObject26ProcessGarageDoorBehaviourEv
loc_5a2b7f:
pop edi
pop esi
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
