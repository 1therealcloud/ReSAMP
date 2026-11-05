.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CEventGroup@@QAE@PAVCPed@@@Z:near
extern ??0CPedTasks@@QAE@PAVCPed@@@Z:near
extern ??_7CPedScanner@@6B@:byte
extern ??_7CVehicleScanner@@6B@:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_607140:near
extern sub_4c3e80:near
extern sub_605300:near
extern unk_86c928:byte
extern unk_86c930:byte
extern unk_86c934:byte
public _ZN16CPedIntelligenceC2EP4CPed
public loc_6072d3
.text segment byte public use32 'CODE'
_ZN16CPedIntelligenceC2EP4CPed:
push -1
push offset _eh_handler_607140
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, ecx
push edi
push ebp
lea ecx, [esi + 4]
mov dword ptr [esp + 014h], esi
mov dword ptr [esi], ebp
call near ptr ??0CPedTasks@@QAE@PAVCPed@@@Z
xor ebx, ebx
push ebp
lea ecx, [esi + 034h]
mov dword ptr [esp + 020h], ebx
call near ptr sub_4c3e80
push ebp
lea ecx, [esi + 068h]
mov byte ptr [esp + 020h], 1
call near ptr ??0CEventGroup@@QAE@PAVCPed@@@Z
or eax, 0FFFFFFFFh
mov dword ptr [esi + 0B4h], eax
mov dword ptr [esi + 0B8h], eax
mov ecx, dword ptr ds:[unk_86c928]
mov dword ptr [esi + 0BCh], ecx
mov edx, dword ptr ds:[unk_86c928]
mov dword ptr [esi + 0C0h], edx
mov dword ptr [esi + 0C4h], 3
mov dword ptr [esi + 0C8h], 041700000h
mov ecx, dword ptr ds:[unk_86c934]
mov dword ptr [esi + 0CCh], ecx
mov byte ptr [esi + 0D0h], al
mov byte ptr [esi + 0D1h], bl
mov byte ptr [esi + 0D2h], bl
mov dword ptr [esi + 0D8h], ebx
mov dword ptr [esi + 0DCh], ebx
mov edx, 010h
mov ecx, edx
xor eax, eax
lea edi, [esi + 0E0h]
rep stosd
mov dword ptr [esi + 0120h], ebx
mov dword ptr [esi + 0DCh], edx
mov dword ptr [esi + 0D4h], offset ??_7CVehicleScanner@@6B@
mov dword ptr [esi + 0128h], ebx
mov dword ptr [esi + 012Ch], ebx
mov ecx, edx
lea edi, [esi + 0130h]
rep stosd
mov dword ptr [esi + 0170h], ebx
mov dword ptr [esi + 012Ch], edx
mov dword ptr [esi + 0124h], offset ??_7CPedScanner@@6B@
mov byte ptr [esi + 0174h], bl
mov dword ptr [esi + 0178h], ebx
mov dword ptr [esi + 017Ch], ebx
mov byte ptr [esi + 0180h], bl
mov byte ptr [esi + 0181h], bl
mov byte ptr [esi + 0188h], bl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea ecx, [esi + 018Ch]
mov dword ptr [esi + 0178h], edx
mov dword ptr [esi + 017Ch], ebx
mov byte ptr [esi + 0180h], 1
call near ptr sub_605300
mov byte ptr [esi + 0260h], bl
mov word ptr [esi + 0270h], bx
mov word ptr [esi + 0272h], bx
mov dword ptr [esi + 0274h], ebx
mov dword ptr [esi + 0278h], ebx
mov ebp, dword ptr [ebp + 0598h]
cmp ebp, 7
jl short loc_6072d3
cmp ebp, 010h
jg short loc_6072d3
mov eax, dword ptr ds:[unk_86c930]
mov dword ptr [esi + 0C0h], eax
mov ecx, dword ptr ds:[unk_86c930]
mov dword ptr [esi + 0BCh], ecx
loc_6072d3:
mov ecx, dword ptr [esp + 014h]
xor edx, edx
mov dword ptr [esi + 0288h], edx
mov dword ptr [esi + 028Ch], edx
pop edi
mov dword ptr [esi + 0290h], edx
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h
.text ends
end
