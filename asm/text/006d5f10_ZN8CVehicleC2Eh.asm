.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntityC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh:near
extern _ZN9CPhysicalC2Ev:near
extern _ZTV8CVehicle:byte
extern _eh_handler_6d5f10:near
extern _rand:near
extern fZero:byte
extern sub_6d5e20:near
extern unk_858c7c:byte
public _ZN8CVehicleC2Eh
public loc_6d5ff6
public loc_6d5ff8
public loc_6d6072
.text segment byte public use32 'CODE'
_ZN8CVehicleC2Eh:
push -1
push offset _eh_handler_6d5f10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN9CPhysicalC2Ev
xor ebx, ebx
lea ecx, [esi + 0138h]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi], offset _ZTV8CVehicle
call near ptr _ZN21CAEVehicleAudioEntityC2Ev
lea ecx, [esi + 0390h]
mov byte ptr [esp + 018h], 1
call near ptr sub_6d5e20
mov al, byte ptr [esi + 036h]
mov ecx, dword ptr [esi + 01Ch]
and al, 0FAh
or al, 2
mov byte ptr [esi + 036h], al
mov al, byte ptr [esi + 042Ch]
or ecx, 0200000h
mov dword ptr [esi + 01Ch], ecx
mov cl, byte ptr [esp + 020h]
and al, 0F8h
mov dword ptr [esi + 058Ch], ebx
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 0498h], ebx
mov byte ptr [esi + 04B4h], 1
mov dword ptr [esi + 04B8h], ebx
mov dword ptr [esi + 04BCh], ebx
mov byte ptr [esi + 04A4h], cl
mov word ptr [esi + 045Eh], bx
mov byte ptr [esi + 0428h], 0B0h
mov byte ptr [esi + 0429h], bl
mov byte ptr [esi + 042Ah], 020h
mov byte ptr [esi + 042Bh], bl
mov byte ptr [esi + 042Ch], al
call near ptr _rand
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d5ff6
mov eax, 1
jmp short loc_6d5ff8
loc_6d5ff6:
xor eax, eax
loc_6d5ff8:
mov dl, byte ptr [esi + 042Ch]
and al, 1
shl al, 3
and dl, 7
or al, dl
mov byte ptr [esi + 042Ch], al
mov al, byte ptr [esi + 042Fh]
and al, 0F0h
push ebx
push esi
mov byte ptr [esi + 042Dh], 050h
mov byte ptr [esi + 042Eh], 064h
mov byte ptr [esi + 042Fh], al
call near ptr _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
add esp, 8
mov word ptr [esi + 04A6h], bx
mov dword ptr [esi + 04C0h], 0447A0000h
mov dword ptr [esi + 0460h], ebx
mov byte ptr [esi + 0484h], bl
mov byte ptr [esi + 0485h], bl
mov byte ptr [esi + 0486h], bl
mov byte ptr [esi + 0487h], bl
mov byte ptr [esi + 0488h], 8
xor eax, eax
lea ecx, [esi + 0464h]
loc_6d6072:
mov dword ptr [ecx], ebx
movzx edx, byte ptr [esi + 0488h]
inc eax
add ecx, 4
cmp eax, edx
jl short loc_6d6072
mov dl, byte ptr [esi + 04A9h]
mov al, byte ptr [esi + 042Ch]
mov cl, byte ptr [esi + 04A8h]
mov edi, dword ptr [esi + 040h]
and dl, 0F0h
mov byte ptr [esi + 04A9h], dl
mov dl, 09Fh
and al, dl
mov byte ptr [esi + 042Ch], al
and cl, 0E0h
mov byte ptr [esi + 04A8h], cl
mov eax, 0FFFFFFFFh
mov byte ptr [esi + 0508h], al
or edi, 010000000h
mov byte ptr [esi + 048Bh], al
mov dword ptr [esi + 040h], edi
mov word ptr [esi + 04DEh], bx
mov dword ptr [esi + 04E0h], ebx
mov byte ptr [esi + 04ACh], bl
mov dword ptr [esi + 04D8h], ebx
mov dword ptr [esi + 0490h], ebx
mov dword ptr [esi + 04D4h], ebx
mov word ptr [esi + 04DCh], bx
mov byte ptr [esi + 04AAh], bl
mov dword ptr [esi + 0514h], ebx
mov byte ptr [esi + 0518h], bl
mov byte ptr [esi + 0519h], bl
mov byte ptr [esi + 04ECh], bl
mov dword ptr [esi + 04C4h], ebx
mov dword ptr [esi + 04C8h], ebx
mov dword ptr [esi + 04CCh], ebx
mov dword ptr [esi + 04D0h], ebx
mov word ptr [esi + 045Ch], bx
mov dword ptr [esi + 04F8h], 1
mov dword ptr [esi + 04FCh], ebx
mov dword ptr [esi + 0500h], ebx
mov dword ptr [esi + 0504h], ebx
mov dword ptr [esi + 050Ch], ebx
mov dword ptr [esi + 04E8h], ebx
mov dword ptr [esi + 04E4h], ebx
mov dword ptr [esi + 048Ch], ebx
mov byte ptr [esi + 0511h], bl
mov byte ptr [esi + 0512h], bl
mov byte ptr [esi + 051Ah], bl
mov byte ptr [esi + 0540h], bl
mov byte ptr [esi + 056Ch], bl
mov dword ptr [esi + 0384h], ebx
mov dword ptr [esi + 038Ch], ebx
mov byte ptr [esi + 03BAh], bl
mov byte ptr [esi + 03BBh], bl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03ACh], ecx
and byte ptr [esi + 03DBh], 0FBh
mov word ptr [esi + 059Ah], ax
mov word ptr [esi + 0598h], ax
mov dword ptr [esi + 059Ch], ebx
mov dword ptr [esi + 0578h], ebx
mov dword ptr [esi + 057Ch], ebx
mov dword ptr [esi + 0580h], ebx
mov dword ptr [esi + 0588h], ebx
lea edi, [esi + 043Ah]
mov ecx, 7
rep stosd
stosw
mov al, byte ptr [esi + 04A8h]
and al, dl
mov dword ptr [esi + 0458h], 03F800000h
mov byte ptr [esi + 0489h], bl
mov byte ptr [esi + 048Ah], bl
mov byte ptr [esi + 051Bh], bl
mov byte ptr [esi + 0513h], bl
mov byte ptr [esi + 04A8h], al
call near ptr _rand
cdq
mov ecx, 0Fh
idiv ecx
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esi + 04B0h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0430h], edx
pop edi
mov dword ptr [esi + 0574h], 048484848h
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
