.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EAX_GUIDS:byte
extern unk_859150:byte
extern unk_859154:byte
extern unk_859158:byte
extern unk_85915c:byte
extern unk_859340:byte
extern unk_859390:byte
extern unk_85efdc:byte
extern unk_85efe0:byte
extern unk_85efe4:byte
extern unk_85efe8:byte
public sub_4d8490
public loc_4d8620
public loc_4d862e
public loc_4d863f
public loc_4d864d
public loc_4d8663
.text segment byte public use32 'CODE'
sub_4d8490:
sub esp, 05Ch
mov eax, dword ptr ds:[unk_859150]
mov edx, dword ptr ds:[unk_859158]
push esi
mov esi, ecx
mov ecx, dword ptr ds:[unk_859154]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 050h], eax
mov eax, dword ptr ds:[unk_85915c]
lea ecx, [esp + 028h]
mov dword ptr [esp + 04Ch], ecx
push 0
mov dword ptr [esp + 060h], eax
lea ecx, [esp + 010h]
push ecx
mov eax, 1
mov word ptr [esp + 032h], ax
mov word ptr [esp + 030h], ax
mov eax, dword ptr [esi + 0DA0h]
lea ecx, [esp + 044h]
push ecx
mov dword ptr [esp + 04Ch], 010h
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 048h], 024h
mov dword ptr [esp + 064h], edx
mov dword ptr [esp + 050h], 0400h
mov word ptr [esp + 044h], 0
mov word ptr [esp + 042h], 010h
mov dword ptr [esp + 038h], 0AC44h
mov dword ptr [esp + 03Ch], 015888h
mov word ptr [esp + 040h], 2
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 0Ch]
test eax, eax
jl near ptr loc_4d8663
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
lea ecx, [esp + 8]
push ecx
push offset unk_859390
push eax
call dword ptr [edx]
test eax, eax
jl near ptr loc_4d8663
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je near ptr loc_4d863f
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr loc_4d864d
mov edx, dword ptr [eax]
lea ecx, [esp + 4]
push ecx
push offset unk_859340
push eax
call dword ptr [edx]
test eax, eax
jne near ptr loc_4d862e
mov edx, dword ptr ds:[unk_85efdc]
mov eax, dword ptr ds:[unk_85efe0]
mov ecx, dword ptr ds:[unk_85efe4]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr ds:[unk_85efe8]
push 010h
mov dword ptr [esp + 028h], edx
lea edx, [esp + 01Ch]
push edx
push 0
push 0
push 2
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 018h]
push offset EAX_GUIDS
mov dword ptr [esp + 028h], 2
mov dword ptr [esp + 02Ch], 0FFFFFC18h
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
test eax, eax
jl short loc_4d8620
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
push 4
lea edx, [esp + 014h]
push edx
push 0
push 0
push 2
push offset unk_85efdc
push eax
call dword ptr [ecx + 010h]
test eax, eax
jl short loc_4d8620
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
push 4
lea edx, [esp + 018h]
push edx
push 0
push 0
push 5
push offset unk_85efdc
push eax
call dword ptr [ecx + 010h]
test eax, eax
jl short loc_4d8620
mov byte ptr [esi + 0DA8h], 1
loc_4d8620:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_4d862e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d862e:
mov al, byte ptr [esi + 0DA8h]
test al, al
jne short loc_4d863f
mov byte ptr [esi + 0DA8h], 2
loc_4d863f:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_4d864d
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4d864d:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
mov dword ptr [esp + 8], 0
je short loc_4d8663
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d8663:
pop esi
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
