.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aNoname:byte
extern unk_859d48:byte
extern unk_859d4a:byte
public _ZN14CRunningScript4InitEv
.text segment byte public use32 'CODE'
_ZN14CRunningScript4InitEv:
mov edx, ecx
mov ecx, dword ptr ds:[aNoname]
lea eax, [edx + 8]
mov dword ptr [eax], ecx
mov cx, word ptr ds:[unk_859d48]
mov word ptr [eax + 4], cx
mov cl, byte ptr ds:[unk_859d4a]
push ebx
xor ebx, ebx
push edi
mov byte ptr [eax + 6], cl
mov dword ptr [edx + 010h], ebx
mov dword ptr [edx + 4], ebx
mov dword ptr [edx], ebx
mov dword ptr [edx + 014h], ebx
xor eax, eax
lea edi, [edx + 018h]
mov ecx, 8
rep stosd
mov word ptr [edx + 038h], bx
mov dword ptr [edx + 0CCh], ebx
mov byte ptr [edx + 0C4h], bl
mov byte ptr [edx + 0C5h], bl
mov byte ptr [edx + 0C6h], bl
mov byte ptr [edx + 0C7h], bl
mov byte ptr [edx + 0C8h], bl
lea edi, [edx + 03Ch]
mov ecx, 022h
mov byte ptr [edx + 0C9h], 0FFh
rep stosd
pop edi
mov word ptr [edx + 0D0h], bx
mov byte ptr [edx + 0D2h], bl
mov byte ptr [edx + 0D4h], bl
mov dword ptr [edx + 0D8h], ebx
mov byte ptr [edx + 0DCh], bl
mov byte ptr [edx + 0D3h], 1
pop ebx
ret
db 090h,090h
.text ends
end
