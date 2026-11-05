.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf:near
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_8cc278:byte
extern unk_8cc27c:byte
extern unk_8cc280:byte
extern unk_8cc284:byte
extern unk_8cc288:byte
extern unk_8cc28c:byte
extern unk_8cc290:byte
extern unk_8cc294:byte
extern unk_8cc298:byte
public _ZN25CAEWaterCannonAudioEntity7ServiceEv
public loc_50312e
public loc_503248
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity7ServiceEv:
push ecx
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 07Ch]
test al, al
push edi
mov edi, dword ptr [esi + 4]
mov byte ptr [esp + 0Ch], 0
je near ptr loc_503248
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_503248
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_503248
movsx eax, word ptr [edi + 4]
mov cl, byte ptr [eax + edi*1 + 030Ch]
test cl, cl
je short loc_50312e
cmp dword ptr [edi], 0
je short loc_50312e
mov byte ptr [esp + 0Ch], 1
loc_50312e:
mov ecx, dword ptr ds:[unk_8cc280]
push ecx
mov ebx, dword ptr [esp + 010h]
sub esp, 0Ch
lea edx, [eax + eax*2 + 3]
mov ecx, esp
lea eax, [edi + edx*4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr ds:[unk_8cc27c]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr ds:[unk_8cc278]
push ecx
push edx
push 0
push 0
push 0
push ebx
mov ecx, esi
call near ptr _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf
mov eax, dword ptr ds:[unk_8cc28c]
push eax
movsx eax, word ptr [edi + 4]
inc eax
lea ecx, [eax + eax*2]
sub esp, 0Ch
lea edx, [edi + ecx*4]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr ds:[unk_8cc288]
mov dword ptr [eax + 8], edx
mov eax, dword ptr ds:[unk_8cc284]
push eax
push ecx
push 3
push 2
push 1
push ebx
mov ecx, esi
call near ptr _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf
mov edx, dword ptr ds:[unk_8cc298]
push edx
sub esp, 0Ch
mov ecx, esp
lea edi, [esi + 080h]
mov eax, edi
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr ds:[unk_8cc294]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr ds:[unk_8cc290]
push ecx
push edx
xor eax, eax
mov al, byte ptr [esi + 07Dh]
push 3
push 2
push 2
mov ecx, esi
push eax
call near ptr _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf
mov ecx, dword ptr ds:[unk_8cc298]
mov eax, dword ptr [edi]
push ecx
mov ecx, dword ptr [edi + 4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
fld dword ptr ds:[unk_8cc290]
sub esp, 8
fsub dword ptr ds:[unk_858b44]
xor ecx, ecx
mov cl, byte ptr [esi + 07Dh]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_8cc294]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push 3
push 2
push 3
push ecx
mov ecx, esi
call near ptr _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf
loc_503248:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h
.text ends
end
